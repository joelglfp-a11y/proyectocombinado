
package proyecto.accesoadatos.proyecto.controller;

import lombok.Data;

@Data
public class Response {

    public static final int NO_ERROR = 0;
    public static final int NOT_FOUND = 101;
    public static final int INVALID_RANGE = 102;

    public static final String NO_MESSAGE = "";

    private Error error;

    public Response(Error error) {
        this.error = error;
    }
    

    @Data
    public static class Error {
        private long errorCode;
        private String message;

        public Error() {
        }

        public Error(long errorCode, String message) {
            this.errorCode = errorCode;
            this.message = message;
        }
    }

    public static Response noErrorResponse() {
        return new Response(new Error(NO_ERROR, NO_MESSAGE));
    }

    public static Response errorResonse(int errorCode, String errorMessage) {
        return errorResponse(errorCode, errorMessage);
    }

    public static Response errorResponse(int errorCode, String errorMessage) {
        return new Response(new Error(errorCode, errorMessage));
    }
}
